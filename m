From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Tue, 17 Feb 2026 08:27:38 +0000
Message-ID: <448456.c3913043590@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3913043590
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tom-ricci Those ffmpeg plugins look like a great addition, you should consider upstreaming the changes to nixpkgs.


For those trying to get this to work on stable, you might be able to override davinci-resolve package with a custom [`addDriverRunpath`](https://github.com/NixOS/nixpkgs/blob/nixpkgs-unstable/pkgs/by-name/ad/addDriverRunpath/setup-hook.sh) with a path pointing to the working mesa version.
