From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earthly: move to earthbuild 0.8.17
Date: Wed, 19 Nov 2025 20:08:02 +0000
Message-ID: <463269.c3554442938@nixpkgs.nixlore.dev>
In-Reply-To: <463269@nixpkgs.nixlore.dev>
References: <463269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463269#issuecomment-3554442938
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new docker image: `    "-X main.DefaultBuildkitdImage=docker.io/earthbuild/buildkitd:v${version}"`
lacks 0.8.15 version and 0.8.17 is still in a pre-release state. This PR should probably wait until 0.8.17 is released.
