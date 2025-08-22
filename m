From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gradia: quick color selector not working in v1.9.0
Date: Fri, 22 Aug 2025 21:12:34 +0000
Message-ID: <435982.c3215673857@nixpkgs.nixlore.dev>
In-Reply-To: <435982@nixpkgs.nixlore.dev>
References: <435982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435982#issuecomment-3215673857
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When looking at the diff between v1.8.0 and v1.9.0, we can see that the button contained a `self.main_icon = Gtk.Image()` back then and now contains a `self.main_color_box = Gtk.Box()` with the `color-button` class.

[https://github.com/AlexanderVanhee/Gradia/compare/v1.8.0...v1.9.0#diff-e719af2d3816dc6ff2d9f9160a8c80f79dc2e950928e80c32a3af6039938c438R64](https://github.com/AlexanderVanhee/Gradia/compare/v1.8.0...v1.9.0#diff-e719af2d3816dc6ff2d9f9160a8c80f79dc2e950928e80c32a3af6039938c438R64)
