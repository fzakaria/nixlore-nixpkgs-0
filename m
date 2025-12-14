From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: Don't launch after installed
Date: Sun, 14 Dec 2025 13:00:31 +0000
Message-ID: <466962.c3650944468@nixpkgs.nixlore.dev>
In-Reply-To: <466962@nixpkgs.nixlore.dev>
References: <466962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466962#issuecomment-3650944468
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cannot reproduce this on NixOS with current stable. May be ubuntu related then..? Since bwrap throws an error here, it probably has nothing to do with mesa and the GPU drivers. Though, some more information about your system is probably still really helpful to locate the issue.

Though resolve still does not work because of https://github.com/NixOS/nixpkgs/issues/448456.
