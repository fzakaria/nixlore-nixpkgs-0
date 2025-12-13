From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] build-support/php: improve PHP builder stability
Date: Sat, 13 Dec 2025 16:42:20 +0000
Message-ID: <459254.c3649608393@nixpkgs.nixlore.dev>
In-Reply-To: <459254@nixpkgs.nixlore.dev>
References: <459254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459254#issuecomment-3649608393
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I run a review in GHA yesterday and I saw this on Darwin:
> 
> ```
>  error: Cannot build '/nix/store/0rzxpjxwvlb66gwz06alk5jypqaxdmiw-composer-vendor-2.9.2.drv'.
>        Reason: builder failed with exit code 1.
>        Output paths:
>          /nix/store/nh5i5f4w7zchb38wdxiwjvcfnddnzzkm-composer-vendor-2.9.2
>        Last 25 log lines:
>        >   - Installing symfony/polyfill-php84 (v1.33.0): Cloning d8ced4d875
>        >     Install of symfony/polyfill-php84 failed
>        >   - Installing symfony/process (v5.4.47): Cloning 5d1662fb32
>        >     Install of symfony/process failed
>        >
>        > In Git.php line 602:
>        >                                                                                
>        >   Failed to clone https://github.com/composer/ca-bundle.git via https, ssh pr  
>        >   otocols, aborting.                                                           
>        >                                                                                
>        >   - https://github.com/composer/ca-bundle.git                                  
>        >     Cloning into '/nix/build/nix-12417-3121387964/source/vendor/composer/ca-b  
>        >   undle'...                                                                    
>        >     fatal: unable to access 'https://github.com/composer/ca-bundle.git/': Cou  
>        >   ld not resolve host: github.com (Could not contact DNS servers)              
>        >                                                                                
>        >   - git@github.com:composer/ca-bundle.git                                      
>        >     Cloning into '/nix/build/nix-12417-3121387964/source/vendor/composer/ca-b  
>        >   undle'...                                                                    
>        >     error: cannot run ssh: No such file or directory                           
>        >     fatal: unable to fork                                                      
>        >                                                                                
>        >
> ```
> 
> https://github.com/piotrkwiecinski/nixpkgs-review-gha/actions/runs/20075101633/job/57587284027
> 
> I'll try to run it with the latest changes

I don't have a Darwin machine to work on this, can you help me figuring out how to fix the issue ?
