From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libmamba: 2.4.0 -> 2.6.2
Date: Tue, 02 Jun 2026 12:54:22 +0000
Message-ID: <522767.c4602578360@nixpkgs.nixlore.dev>
In-Reply-To: <522767@nixpkgs.nixlore.dev>
References: <522767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522767#issuecomment-4602578360
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please explain the purpose of the wrapProgram call? It breaks the mamba shell init and since I'm not sure why it's there in the first place I don't know whether it should just be undone or whether we need to support these env variables some other way.
