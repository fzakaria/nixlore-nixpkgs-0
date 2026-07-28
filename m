From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: do not loose --config default flag when supplying custom flags via extraOptions
Date: Tue, 28 Jul 2026 19:16:53 +0000
Message-ID: <541175.r4801027421@nixpkgs.nixlore.dev>
In-Reply-To: <541175@nixpkgs.nixlore.dev>
References: <541175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541175#pullrequestreview-4801027421
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What you are suggesting is a different interpretation of the option but with worse documentation (implicit behavior). It does not remove the ambiguity.

Would you mind trying to argue for your change? Because I am not convinced yet.

If you are trying to make this clearer and point users to `options.services.music-assistant.extraOptions.default`, you could update the example (and description) to use (or mention) `options.services.music-assistant.extraOptions.default` instead.
