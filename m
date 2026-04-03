From: "jakumule" <jakumule@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Fri, 03 Apr 2026 08:57:21 +0000
Message-ID: <503451.c4182617987@nixpkgs.nixlore.dev>
In-Reply-To: <503451@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#issuecomment-4182617987
X-GitHub-Login: jakumule
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason for the wrapper to be outside of the main build process (e.g. needs network)? It make the build process more complex and should be properly documented in this case (why it should exist separately)
