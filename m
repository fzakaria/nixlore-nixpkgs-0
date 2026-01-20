From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-additional-guestagents: remove unused inputs
Date: Tue, 20 Jan 2026 11:14:23 +0000
Message-ID: <479581.c3772349941@nixpkgs.nixlore.dev>
In-Reply-To: <479581@nixpkgs.nixlore.dev>
References: <479581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479581#issuecomment-3772349941
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>useless as a package

I agree for most cases. However, I'm not sure if there are really no use cases to load guest agents from VM images outside of Lima.

>we'd have lima and lima-full?

My [original idea](https://github.com/NixOS/nixpkgs/pull/415093) was adding `limaMinimal` and `lima`, similar to `gitMinimal`. I don't have a strong opinion about the names, and I also noticed the `-full` pattern in this repository.

Even if we don't need to expose the `lima-additional-guestagents` to users, this separation helps us share the binary cache between `lima` and `lima-full`.
