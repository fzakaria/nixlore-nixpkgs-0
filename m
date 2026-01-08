From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ws-butler: avoid `fetchFromSavannah`
Date: Thu, 08 Jan 2026 08:12:14 +0000
Message-ID: <477666.c3722692975@nixpkgs.nixlore.dev>
In-Reply-To: <477666@nixpkgs.nixlore.dev>
References: <477666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477666#issuecomment-3722692975
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an addendum, this PR should be backported, but there's also the question of whether we'd want to backport a future fetchFromSavannah removal since it's not going to be functional in stable and so the question is how to communicate that, something that's going to take up too much time here.
