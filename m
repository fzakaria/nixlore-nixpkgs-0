From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burpsuite: fix wordlists not available in file picker
Date: Thu, 05 Feb 2026 18:40:53 +0000
Message-ID: <486993.c3855489144@nixpkgs.nixlore.dev>
In-Reply-To: <486993@nixpkgs.nixlore.dev>
References: <486993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486993#issuecomment-3855489144
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also add the Wordlists Package in targetPkgs and add it to /usr/share/wordlists in the bubblewrap directly so no configuration on the host is needed, what do you think of that?
