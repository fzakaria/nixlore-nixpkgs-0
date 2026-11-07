From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hdf5_2: make default version
Date: Sat, 07 Nov 2026 01:32:40 +0000
Message-ID: <584219.c6700395817@nixpkgs.nixlore.dev>
In-Reply-To: <584219@nixpkgs.nixlore.dev>
References: <584219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584219#issuecomment-6700395817
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When we were messing with the PR adding hdf5 2, there is a way to select the ABI that the library provides. But we were unable to make it work. If it could work then we would only need one version built for different ABIs if anything hasn't been updated.
