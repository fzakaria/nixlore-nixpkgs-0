From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] darwin.apple-source-releases: 15.2 -> 15.6
Date: Thu, 23 Oct 2025 15:44:10 +0000
Message-ID: <454402.rc2455687706@nixpkgs.nixlore.dev>
In-Reply-To: <454402.patch.f01a6b3deee6@nixpkgs.nixlore.dev>
References: <454402@nixpkgs.nixlore.dev> <454402.patch.f01a6b3deee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454402#discussion_r2455687706
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/dyld/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/dyld/meson.build.in
> @@ -86,6 +87,79 @@ lsl_dep = declare_dependency(
> [...]
> +        'mach_o/Fixups.cpp',
> +        'mach_o/FunctionStarts.cpp',
> +        'mach_o/FunctionVariants.cpp',
> +        'mach_o/GradedArchitectures.cpp',
> +        'mach_o/Header.cpp',
> +        'mach_o/Image.cpp',
> +        'mach_o/Instructions.cpp',
> +        # 'mach_o/LinkerOptimizationHints.cpp',

Is there a reason for the omission here? I see `mach_o_writer/LinkerOptimizationHintsWriter.cpp` is still included.
