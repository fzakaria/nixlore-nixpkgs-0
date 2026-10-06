From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nheko: unusably slow scrolling
Date: Tue, 06 Oct 2026 18:40:20 +0000
Message-ID: <570910.c6023018658@nixpkgs.nixlore.dev>
In-Reply-To: <570910@nixpkgs.nixlore.dev>
References: <570910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570910#issuecomment-6023018658
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more a bug in Qt6 than nheko, from what I understand. Hasn't this been reported there?

Anyway, I think that this workaround is not acceptable: depending on kirigami would increase the closure size by 400MB and would break darwin. I guess it could be a variant, like you suggest, but I'm not keen on maintaining a patch that spans 22 files downstream.
