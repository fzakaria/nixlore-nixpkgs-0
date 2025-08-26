From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adios2: force use of -fallow-argument-mismatch
Date: Tue, 26 Aug 2025 19:50:19 +0000
Message-ID: <436512.c3225529284@nixpkgs.nixlore.dev>
In-Reply-To: <436512@nixpkgs.nixlore.dev>
References: <436512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436512#issuecomment-3225529284
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related hydra log: https://hydra.nixos.org/build/305727382/nixlog/1
However, there is merely useful information relating to why 
`check_fortran_compiler_flag("-fallow-argument-mismatch" ADIOS2_USE_Fortran_flag_argument_mismatch)`
failed.
We can only see 
```
-- Performing Test ADIOS2_USE_Fortran_flag_argument_mismatch
-- Performing Test ADIOS2_USE_Fortran_flag_argument_mismatch - Failed
```

We need `cmake --debug-trycompile ..` to dig into what happend during `check_fortran_compiler_flag`
