From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordvpn: init at 4.2.0 (package only)
Date: Mon, 06 Oct 2025 18:03:51 +0000
Message-ID: <439308.c3373141951@nixpkgs.nixlore.dev>
In-Reply-To: <439308@nixpkgs.nixlore.dev>
References: <439308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439308#issuecomment-3373141951
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changes:

- rebase on latest master
- use `overrideAttrs` directly to avoid 200mb at nixpkgs eval
- add example usage to long description
- correct add maintainer commit message

verified that both openvpn and nordlynx technologies work as expected.
