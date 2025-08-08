From: "74k1" <74k1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: doesn't work anymore
Date: Fri, 08 Aug 2025 12:25:18 +0000
Message-ID: <430433.c3167713548@nixpkgs.nixlore.dev>
In-Reply-To: <430433@nixpkgs.nixlore.dev>
References: <430433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430433#issuecomment-3167713548
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Salut

Just to let everyone here know, I went ahead and contacted @pinage404 directly to try to solve his issue.

The steps outlined in https://github.com/NixOS/nixpkgs/pull/431395#issuecomment-3161532401 seem to have worked for them. 👍

@drupol / @shivaraj-bh
Would it be a good idea to add something like a `preStart` script to the NixOS module for everyone below 0.6.18, so that they won't have to experience data losses?
