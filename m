From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seconlay: init at 0-unstable-2026-03-30
Date: Fri, 03 Apr 2026 14:47:00 +0000
Message-ID: <502716.c4183780322@nixpkgs.nixlore.dev>
In-Reply-To: <502716@nixpkgs.nixlore.dev>
References: <502716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502716#issuecomment-4183780322
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the checks for `darwin` I assume, that we need to set `meta.platforms = [ "x86_64-linux" "aarch64-linux" ];` to make the pipeline green and use the officially supported architectures of seconlay. @malikwirin

done
are there plans to support other BSD derivations next to darwin? setting `meta.platforms` to `unix` would also be an option then
