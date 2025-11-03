From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Mon, 03 Nov 2025 23:59:31 +0000
Message-ID: <442017.rc2488195936@nixpkgs.nixlore.dev>
In-Reply-To: <442017.patch.2f1e987df5ba@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev> <442017.patch.2f1e987df5ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#discussion_r2488195936
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/cmake.section.md b/doc/hooks/cmake.section.md
> @@ -16,9 +16,35 @@ You can disable this hook’s behavior by setting `configurePhase` to a custom v
>  
>  ### CMake Exclusive Variables {#cmake-exclusive-variables}
>  
> +#### `cmakeEntries` {#cmake-entries}

Is there prior art in Nixpkgs that we can refer to here, such as for another build system?
