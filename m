From: "wenjinnn" <wenjinnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: 1.61.0 -> 1.62.0
Date: Mon, 19 Oct 2026 14:12:32 +0000
Message-ID: <574513.rc4314843357@nixpkgs.nixlore.dev>
In-Reply-To: <574513.patch.d20ad4e313b2@nixpkgs.nixlore.dev>
References: <574513@nixpkgs.nixlore.dev> <574513.patch.d20ad4e313b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574513#discussion_r4314843357
X-GitHub-Login: wenjinnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jd/jdt-language-server/package.nix b/pkgs/by-name/jd/jdt-language-server/package.nix

```suggestion
  jdk25,
```
Since jdt-language-server 1.62.0, it required jdk25 or above
