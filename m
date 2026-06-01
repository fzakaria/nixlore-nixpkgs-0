From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapGAppsHook: prepare for structuredAttrs
Date: Mon, 01 Jun 2026 06:48:36 +0000
Message-ID: <511330.c4590198442@nixpkgs.nixlore.dev>
In-Reply-To: <511330@nixpkgs.nixlore.dev>
References: <511330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511330#issuecomment-4590198442
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, maybe we want to skip `lib` output by default/handle only `out` & `bin` to prevent cycles like #526575.
