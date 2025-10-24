From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcovr: 8.3 -> 8.4, build from source, enable tests; yaxmldiff: init at 0.2.0
Date: Fri, 24 Oct 2025 19:19:42 +0000
Message-ID: <451042.c3444579747@nixpkgs.nixlore.dev>
In-Reply-To: <451042@nixpkgs.nixlore.dev>
References: <451042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451042#issuecomment-3444579747
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the hash is probably unstable because of leaveDotGit. If leaveDotGit is only used to make hatch-vcs happy, consider using the SETUPTOOLS_SCM_PRETEND_VERSION described here https://github.com/ofek/hatch-vcs?tab=readme-ov-file#version-source-environment-variables
