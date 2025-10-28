From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quodlibet: don't use Xine unnecessarily
Date: Tue, 28 Oct 2025 15:38:38 +0000
Message-ID: <456457.c3457138446@nixpkgs.nixlore.dev>
In-Reply-To: <456457@nixpkgs.nixlore.dev>
References: <456457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456457#issuecomment-3457138446
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, they last contributed in 2020 and should be removed instead.

Looking at the diff this disables Xine by default when Gstreamer is enabled. But we don't have the opposite relationship. Is it bad to have both enabled? Should we assert to make sure only one is enabled?
