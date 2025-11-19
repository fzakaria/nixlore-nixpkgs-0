From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishin: add mpv to path
Date: Wed, 19 Nov 2025 18:14:21 +0000
Message-ID: <459155.r3484122389@nixpkgs.nixlore.dev>
In-Reply-To: <459155@nixpkgs.nixlore.dev>
References: <459155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459155#pullrequestreview-3484122389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Using propagatedBuildInputs for such cases is problematic as it propagates up to everything. Instead makeWrapper should be used instead.
