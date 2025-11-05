From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: go build with 1.25 no longer static
Date: Wed, 05 Nov 2025 16:30:09 +0000
Message-ID: <456953.c3492194024@nixpkgs.nixlore.dev>
In-Reply-To: <456953@nixpkgs.nixlore.dev>
References: <456953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456953#issuecomment-3492194024
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swapping to conditioning on `CGO_ENABLED` seems simple enough to do quickly, I've put up #458867 for it. I'm just not sure if we should. 😅
