From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpich: add dev and bin outputs
Date: Fri, 03 Apr 2026 14:25:13 +0000
Message-ID: <501334.c4183696565@nixpkgs.nixlore.dev>
In-Reply-To: <501334@nixpkgs.nixlore.dev>
References: <501334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501334#issuecomment-4183696565
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it makes more sense to add a new slurm test that uses mpich instead. At the very least, you're right that the test will need to be skipped if PMIX is enabled.
