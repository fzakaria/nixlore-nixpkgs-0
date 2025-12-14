From: "Zeor-Xain" <Zeor-Xain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: Don't launch after installed
Date: Sun, 14 Dec 2025 17:53:35 +0000
Message-ID: <466962.c3651756766@nixpkgs.nixlore.dev>
In-Reply-To: <466962@nixpkgs.nixlore.dev>
References: <466962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466962#issuecomment-3651756766
X-GitHub-Login: Zeor-Xain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though resolve still does not work because of [#448456](https://github.com/NixOS/nixpkgs/issues/448456).

Thank you for this information; I really appreciate it.

> cannot reproduce this on NixOS with current stable. May be ubuntu related then..? Since bwrap throws an error here, it probably has nothing to do with mesa and the GPU drivers. Though, some more information about your system is probably still really helpful to locate the issue.

Thank you for your feedback. The [original post](https://github.com/NixOS/nixpkgs/issues/466962#issue-3683162384) included `nix-shell -p nix-info --run "nix-info -m"`.
Some additional information:
```
❯ cat -pp /etc/os-*
PRETTY_NAME="Ubuntu 24.04.3 LTS"
NAME="Ubuntu"
VERSION_ID="24.04"
VERSION="24.04.3 LTS (Noble Numbat)"
VERSION_CODENAME=noble
ID=ubuntu
ID_LIKE=debian
HOME_URL="https://www.ubuntu.com/"
SUPPORT_URL="https://help.ubuntu.com/"
BUG_REPORT_URL="https://bugs.launchpad.net/ubuntu/"
PRIVACY_POLICY_URL="https://www.ubuntu.com/legal/terms-and-policies/privacy-policy"
UBUNTU_CODENAME=noble
LOGO=ubuntu-logo

❯ nix-build '<nixpkgs>' -A davinci-resolve --show-trace
/nix/store/mglg8809kg0pyijwsidjlwzmkm3f9ak6-davinci-resolve-20.2.3
```
Could you indicate anything else that might be relevant?
