From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudPackages: add assistant
Date: Wed, 07 Oct 2026 05:27:10 +0000
Message-ID: <568349.c6031598274@nixpkgs.nixlore.dev>
In-Reply-To: <568349@nixpkgs.nixlore.dev>
References: <568349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568349#issuecomment-6031598274
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer a custom module for this. If I'm not mistaken, the worker process is optional, but kind of necessary to get acceptable latency for picking up new tasks.
