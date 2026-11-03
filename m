From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virtualbox: avoid rebuilding for extpack; fix VBoxVolInfo and VBoxDxVk
Date: Tue, 03 Nov 2026 11:30:58 +0000
Message-ID: <579213.c6602665057@nixpkgs.nixlore.dev>
In-Reply-To: <579213@nixpkgs.nixlore.dev>
References: <579213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579213#issuecomment-6602665057
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Yarny0. In the current revision the setuid wrappers force `VBOX_NIX_APP_SHARE_DIR` with `--set` , so the user-supplied value is overwritten before the privileged binary is exec’d.
