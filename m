From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rh: init at 0.2.1
Date: Wed, 17 Jun 2026 19:39:20 +0000
Message-ID: <532525.rc3430963702@nixpkgs.nixlore.dev>
In-Reply-To: <532525.patch.24bb25318272@nixpkgs.nixlore.dev>
References: <532525@nixpkgs.nixlore.dev> <532525.patch.24bb25318272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532525#discussion_r3430963702
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rh/rh/package.nix b/pkgs/by-name/rh/rh/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    license = with licenses; [
> +      mit
> +      asl20
> +    ];
> +    maintainers = with maintainers; [ bkaney ];
> +    mainProgram = "rh";
> +    platforms = platforms.all;
> +  };

```suggestion
  meta = {
    description = "High-performance FHIR toolkit and CLI written in Rust";
    longDescription = ''
      Rust Health (rh) is a modern, high-performance toolkit for working with
      HL7® FHIR®, purpose-built in Rust. Ships as a cross-platform CLI, Rust
      library crates, and WebAssembly-backed npm packages.

      Features include:
      - FHIR resource validation
      - FHIRPath expression evaluation
      - FHIR Shorthand (FSH) compilation
      - CQL to ELM translation
      - FHIR package management
      - VCL (Value Set Composition Language) support
    '';
    homepage = "https://github.com/reason-healthcare/rh";
    changelog = "https://github.com/reason-healthcare/rh/releases/tag/v${version}";
    license = with lib.licenses; [
      mit
      asl20
    ];
    maintainers = with lib.maintainers; [ bkaney ];
    mainProgram = "rh";
    platforms = lib.platforms.all;
  };
```
