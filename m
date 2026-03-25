From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owntracks-frontend: init at 2.15.3
Date: Wed, 25 Mar 2026 16:14:22 +0000
Message-ID: <503243.c4127891378@nixpkgs.nixlore.dev>
In-Reply-To: <503243@nixpkgs.nixlore.dev>
References: <503243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503243#issuecomment-4127891378
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub suggestions are usually not so good as they will usually suggest requesting people that have nothing to do with the package. That being said the implementation looks good on a technical level. Some small notes: I don't think the credit is really necessary as the implantation is so dead simple and has some additional logic so it's also fine without it. Using `https://github.com/owntracks/frontend/releases/tag/v${finalAttrs.version}` as change log is probably better as it will link to the changes of the current version. Other than that it looks good to me :+1:
