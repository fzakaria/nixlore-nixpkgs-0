From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add TuringDB package
Date: Sat, 31 Jan 2026 22:28:01 +0000
Message-ID: <485413.rc2750123739@nixpkgs.nixlore.dev>
In-Reply-To: <485413.r3733779259@nixpkgs.nixlore.dev>
References: <485413@nixpkgs.nixlore.dev> <485413.r3733779259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485413#discussion_r2750123739
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turingdb/default.nix b/pkgs/by-name/tu/turingdb/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +      - Python SDK with comprehensive API
> +    '';
> +    homepage = "https://turingdb.ai";
> +    changelog = "https://github.com/turing-db/turingdb/releases";
> +    license = licenses.bsl11;
> +    platforms = platforms.linux;
> +    mainProgram = "turingdb";
> +  };

```suggestion
  meta = {
    description = "High performance in-memory column-oriented graph database engine";
    longDescription = ''
      TuringDB is a high-performance in-memory column-oriented graph database engine
      designed for analytical and read-intensive workloads. Built from scratch in C++,
      it delivers millisecond query latency on graphs with millions of nodes and edges.

      Key features:
      - 0.1-50ms query latency for analytical queries on 10M+ node graphs
      - Zero-lock concurrency model
      - Git-like versioning system for graphs
      - OpenCypher query language support
      - Python SDK with comprehensive API
    '';
    homepage = "https://turingdb.ai";
    changelog = "https://github.com/turing-db/turingdb/releases";
    license = lib.licenses.bsl11;
    platforms = lib.platforms.linux;
    mainProgram = "turingdb";
  };
```
