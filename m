From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-control-center: depend on gdm for the org.gnome.login-screen schema
Date: Tue, 08 Sep 2026 23:24:52 +0000
Message-ID: <561427.c5593272370@nixpkgs.nixlore.dev>
In-Reply-To: <561427@nixpkgs.nixlore.dev>
References: <561427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561427#issuecomment-5593272370
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should already be in the environment from GNOME Shell. Though I would prefer putting it to g-c-c wrapper still, we already depend on mutter there.
