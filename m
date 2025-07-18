From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdr10plus_tool: 1.7.0 -> 1.7.1
Date: Fri, 18 Jul 2025 09:31:34 +0000
Message-ID: <426181.c3088795191@nixpkgs.nixlore.dev>
In-Reply-To: <426181@nixpkgs.nixlore.dev>
References: <426181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426181#issuecomment-3088795191
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Humm hdr10plus failed. Need to investigate.

I am not quite sure where to start with this, but I’ll play around with it on the weekend:

```
Error: CliError { error: Some(failed to parse manifest at `/build/source/Cargo.toml`                                                                                         
                                                                                                                                                                             
Caused by:                                                                                                                                                                   
    feature `edition2024` is required                                                                                                                                        
                                                                                                                                                                             
    The package requires the Cargo feature called `edition2024`, but that feature is not stabilized in this version of Cargo (1.79.0).                                       
    Consider adding `cargo-features = ["edition2024"]` to the top of Cargo.toml (above the [package] table) to tell Cargo you are opting in to use this unstable feature.    
    See https://doc.rust-lang.org/nightly/cargo/reference/unstable.html#edition-2024 for more information about the status of this feature.                                  
    ), exit_code: 101 }                                                                                                                                                      
```
