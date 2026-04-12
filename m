From: "RaphaelTarita" <RaphaelTarita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpi: doesn't provide mpicc / mpic++ / ... executables, FindMPI.cmake not working
Date: Sun, 12 Apr 2026 18:39:52 +0000
Message-ID: <507669.c4232428116@nixpkgs.nixlore.dev>
In-Reply-To: <507669@nixpkgs.nixlore.dev>
References: <507669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507669#issuecomment-4232428116
X-GitHub-Login: RaphaelTarita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar yes I tried `openmpi.dev` and it made the computer executables available, thanks! FindMPI.cmake also works.

I guess I was just confused because I didn't know about the dev output exists and didn't find any documentation about it, the only thing I found was the issue that suggests that back then, the compiler executables were part of the default output.
