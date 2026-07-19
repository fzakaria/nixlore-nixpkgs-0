From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fail2ban: switch to pyproject
Date: Sun, 19 Jul 2026 22:16:37 +0000
Message-ID: <522379.rc3611457390@nixpkgs.nixlore.dev>
In-Reply-To: <522379.patch.111778ad6e41@nixpkgs.nixlore.dev>
References: <522379@nixpkgs.nixlore.dev> <522379.patch.111778ad6e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522379#discussion_r3611457390
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fail2ban/package.nix b/pkgs/by-name/fa/fail2ban/package.nix

```suggestion
    tag = finalAttrs.version;
```
