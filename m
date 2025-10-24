From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: reindex VectorChord indices
Date: Fri, 24 Oct 2025 17:37:54 +0000
Message-ID: <454606.c3444219983@nixpkgs.nixlore.dev>
In-Reply-To: <454606@nixpkgs.nixlore.dev>
References: <454606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454606#issuecomment-3444219983
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I've added the `COALESCE` for that reason. It works if the extension is available (but not installed), but probably fails if the extension is not loaded, I'll check

I'm still testing, but will open a PR shortly then.
