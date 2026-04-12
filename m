From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpi: doesn't provide mpicc / mpic++ / ... executables, FindMPI.cmake not working
Date: Sun, 12 Apr 2026 09:38:07 +0000
Message-ID: <507669.c4231224082@nixpkgs.nixlore.dev>
In-Reply-To: <507669@nixpkgs.nixlore.dev>
References: <507669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507669#issuecomment-4231224082
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaphaelTarita these executables are available in the `openmpi.dev` output. Could you share a bit more context as to your `FindMPI.cmake` file, and where do you add `openmpi` in your development environment / derivation? If you are building a derivation with `openmpi`, to gain access to `mpicc` you should put `openmpi` in `nativeBuildInputs`.
