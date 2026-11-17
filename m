From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb3: fix build with system libraries
Date: Tue, 17 Nov 2026 10:04:02 +0000
Message-ID: <589390.c6944870331@nixpkgs.nixlore.dev>
In-Reply-To: <589390@nixpkgs.nixlore.dev>
References: <589390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589390#issuecomment-6944870331
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux failure was due to GiHub runner running out of memory, unrelated to the PR and Hydra built it fine before the hook change.
