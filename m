From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Immich: Problems with machine-learning
Date: Fri, 07 Nov 2025 20:06:54 +0000
Message-ID: <459159.c3504681450@nixpkgs.nixlore.dev>
In-Reply-To: <459159@nixpkgs.nixlore.dev>
References: <459159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459159#issuecomment-3504681450
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't changed it. I used my external DB which I'm already using for the docker instance. The modals are downloaded and stored under `/var/cache/immich/clip/XLM-Roberta-Large-Vit-B-16Plus` and `/var/cache/immich/facial-recognition/antelopev2`.

Interesting, on my system they are not here at all. `/var/cache/immich` is completely empty 🤔 

I was going to recommend doing a checksum on it, but I can't verify that would work on my end haha.
