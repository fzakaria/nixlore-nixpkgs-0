From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sticky: 1.32 -> 1.33
Date: Mon, 19 Oct 2026 23:47:28 +0000
Message-ID: <575761.rc4320023280@nixpkgs.nixlore.dev>
In-Reply-To: <575761.rc4319166953@nixpkgs.nixlore.dev>
References: <575761@nixpkgs.nixlore.dev> <575761.rc4319166953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575761#discussion_r4320023280
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/sticky/package.nix b/pkgs/by-name/st/sticky/package.nix

Yes.

```
usr/lib/sticky/sticky.py:22:gettext.install("sticky", "/usr/share/locale", names="ngettext")
usr/lib/sticky/sticky.py:25:STYLE_SHEET_PATH = '/usr/share/sticky/sticky.css'
usr/lib/sticky/manager.py:238:        self.builder.add_from_file('/usr/share/sticky/manager.ui')
```
