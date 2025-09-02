From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: drop gm6k
Date: Tue, 02 Sep 2025 00:50:41 +0000
Message-ID: <437082.c3243475426@nixpkgs.nixlore.dev>
In-Reply-To: <437082@nixpkgs.nixlore.dev>
References: <437082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437082#issuecomment-3243475426
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I have truly yet to understand is why you (@zeuner) goes to such a length to not add your github id to `maintainer-list.nix`. What do you gain from not doing so?

Adding GitHub data to `maintainer-list.nix` is likely to result in people considering the GitHub account to be a reliable contact method. This is not the case. I experienced both cases where notifications were not reliably sent by e-mail, and where login was not reliably possible. Furthermore, GitHub also allows users to deliberately prevent communication, making it an even less reliable communication method. There are even members who want to keep the the communication over GitHub as unreliable as it already is (https://github.com/NixOS/nixpkgs/issues/356607). So, honouring my responsibilities as a maintainer, the most obvious solution is to provide only communication methods over which I have enough control. This way, users can be sure that they can reach me in case of issues with packages I maintain.
