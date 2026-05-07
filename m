From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add Krisp patcher
Date: Thu, 07 May 2026 07:23:33 +0000
Message-ID: <506089.c4395032879@nixpkgs.nixlore.dev>
In-Reply-To: <506089@nixpkgs.nixlore.dev>
References: <506089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506089#issuecomment-4395032879
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This heavily leaks memory on my system. Just leaving Discord open for a couple of hours with this enabled, the Python script ends up consuming around ~40 GB of RAM.
> 
> This might not be related to this.
> 
> I’m experiencing a similar issue when screen sharing is active while using Vesktop. I don’t think this is related to this PR.

No, it's specifically the Python script added in this PR, which I've pulled in as a patch against my nixpkgs.
