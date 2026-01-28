From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextflow: 24.08.0-edge -> 25.10.2
Date: Wed, 28 Jan 2026 17:21:18 +0000
Message-ID: <479574.c3812703923@nixpkgs.nixlore.dev>
In-Reply-To: <479574@nixpkgs.nixlore.dev>
References: <479574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479574#issuecomment-3812703923
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great ! Did you manage to run jobs longer than 10min on slurm ?
I hit this issue back then with the Nextflow version. Basically, the user is unset by nix (due to sandboxing ?) so the submission has not the proper user. 

Either way, you can merge it and I’ll test later.
