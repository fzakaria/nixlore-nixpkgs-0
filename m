From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.system-monitor: fix order for collisions
Date: Fri, 14 Nov 2025 17:57:45 +0000
Message-ID: <461619.c3533920450@nixpkgs.nixlore.dev>
In-Reply-To: <461619@nixpkgs.nixlore.dev>
References: <461619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461619#issuecomment-3533920450
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like [`GIRepository.Repository`](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20GIRepository.Repository&type=code) is used in a bunch of places, and AFAICT `Repository.dup_default()` is the new way of accessing it: https://gjs-docs.gnome.org/girepository30~3.0/girepository.repository#function-dup_default
