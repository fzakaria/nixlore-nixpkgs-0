From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.12.1 -> 2.12.2
Date: Mon, 09 Nov 2026 12:01:50 +0000
Message-ID: <578946.c6739548852@nixpkgs.nixlore.dev>
In-Reply-To: <578946@nixpkgs.nixlore.dev>
References: <578946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578946#issuecomment-6739548852
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhoriguchi The proposed new `fetchzip` hash matches for me:

```
nix-repl> fetchzip {                                                                         
        >   url = "https://web.archive.org/web/20261109003701if_/https://app.netdata.cloud/agent.tar.gz";
        >   hash = "sha256-hA2ynyctynIJXyZFlcTtbm2sIVnMc87x+UMomMX0MvE=";                    
        > }                                                                                  
«derivation /nix/store/jmnzblyi6z6z77a05i8yzc58sqp4lvgh-source.drv»

nix-repl> :b                                                                                 
        > fetchzip {                                                                         
        >   url = "https://web.archive.org/web/20261109003701if_/https://app.netdata.cloud/agent.tar.gz";
        >   hash = "sha256-hA2ynyctynIJXyZFlcTtbm2sIVnMc87x+UMomMX0MvE=";                    
        > }                                                                                  

This derivation produced the following outputs:
  out -> /nix/store/rx22m67vqxqfhvzz6llsd3ink1r4qbw8-source
```

Thanks for investigating this.
