From: "jaudiger" <jaudiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: init at 0.1.6-alpha.1
Date: Thu, 17 Sep 2026 19:39:11 +0000
Message-ID: <554081.c5720155319@nixpkgs.nixlore.dev>
In-Reply-To: <554081@nixpkgs.nixlore.dev>
References: <554081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554081#issuecomment-5720155319
X-GitHub-Login: jaudiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now, 0.1.6-alpha.2 is out, but it doesn't pass the startup test.

What is the error you are seeing after update to 0.1.6-alpha.2 ? I also had an issue after updating the tool (not sure if we had the same issue, though), and resolved it by downloading the Node.js environment: https://github.com/jaudiger/dotfiles/commit/7d01bcbb24b22cdb7ba8627de4e528e181241120. It's kind of a hack, though, I know.
