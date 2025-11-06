From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Immich: Problems with machine-learning
Date: Thu, 06 Nov 2025 19:42:21 +0000
Message-ID: <459159.c3499103582@nixpkgs.nixlore.dev>
In-Reply-To: <459159@nixpkgs.nixlore.dev>
References: <459159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459159#issuecomment-3499103582
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What happens right after you change the machine learning model? Does it successfully download the model? Where is it stored in the file system?

I don't changed it. I used my external DB which I'm already using for the docker instance. The modals are downloaded and stored under `/var/cache/immich/clip/XLM-Roberta-Large-Vit-B-16Plus` and `/var/cache/immich/facial-recognition/antelopev2`.

@Titaniumtown this models are provied from immich. antelopev2 is choosen from the dropdown menu, XLM-Roberta-Large-Vit-B-16Plus can be found [here](https://huggingface.co/immich-app/XLM-Roberta-Large-Vit-B-16Plus).
