From: "CodedNil" <CodedNil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Thu, 23 Apr 2026 20:29:08 +0000
Message-ID: <479368.c4307771240@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-4307771240
X-GitHub-Login: CodedNil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree runtime download makes the most sense, but wonder how that works in implementation. Would it download the launcher every time you run the run the desktop shortcut? I think the launcher is only about 20mb or something right, but how could it be cached with that strategy. Would it download it on launch only if it doesn't exist locally then let the launcher self update somehow after that without nix managing it?
Sorry if silly questions just not sure about these after reading all this thread.
