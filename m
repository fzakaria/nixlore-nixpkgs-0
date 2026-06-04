From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deviceTree: apply_overlays: Use libufdt instead of libfdt
Date: Thu, 04 Jun 2026 14:12:55 +0000
Message-ID: <506429.c4622953356@nixpkgs.nixlore.dev>
In-Reply-To: <506429@nixpkgs.nixlore.dev>
References: <506429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506429#issuecomment-4622953356
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, this has been on my backlog forever. I think this is fine, generally, but I wonder if there's a way to get better errors out of libfdt, or maybe build ufdt as a library or something that doesn't require shelling out, because there's a pretty big overhead here... I've been keeping an eye out on https://github.com/google/dtoolkit but it's not complete yet.
