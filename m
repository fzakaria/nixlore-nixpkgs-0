From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradient-frontend: init at 2.0.1
Date: Sun, 08 Nov 2026 22:47:43 +0000
Message-ID: <579641.c6728226489@nixpkgs.nixlore.dev>
In-Reply-To: <579641@nixpkgs.nixlore.dev>
References: <579641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579641#issuecomment-6728226489
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that PR was invalid because the author referenced a path across by-name. my suggestion uses the existing gradient passthrough, but by adding its own by-name gives it a top level attribute. 

Sorry this is your first PR. My bad.
