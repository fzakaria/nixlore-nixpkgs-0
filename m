From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: split out modular services options to a separate section
Date: Mon, 03 Aug 2026 04:42:01 +0000
Message-ID: <519015.rc3701358612@nixpkgs.nixlore.dev>
In-Reply-To: <519015.patch.336f623d78a7@nixpkgs.nixlore.dev>
References: <519015@nixpkgs.nixlore.dev> <519015.patch.336f623d78a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519015#discussion_r3701358612
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/modules/package-modules.chapter.md b/doc/modules/package-modules.chapter.md
> @@ -0,0 +1,12 @@
> +# Package Modules {#package-modules}
> +
> +Nixpkgs ships modules under `pkgs.<pkg>.<category>`, available to any module-system consumer:

Isn't the namespace here `services`?
```suggestion
Nixpkgs ships modules under `pkgs.<pkg>.services.<category>`, available to any module-system consumer:
```
