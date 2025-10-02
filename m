From: "CodedNil" <CodedNil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.powercalc: init at 1.20.0
Date: Thu, 02 Oct 2025 15:36:03 +0000
Message-ID: <447189.c3361901409@nixpkgs.nixlore.dev>
In-Reply-To: <447189@nixpkgs.nixlore.dev>
References: <447189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447189#issuecomment-3361901409
X-GitHub-Login: CodedNil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've enabled the unit tests and currently have:
388 passed, 294 deselected in 6.60s

I've had to skip a few due to errors, and for many of the tests (all except 86), they needed a mocked filesystem operation thing due to permission errors trying to write files, I'm really not sure if that is the correct way to handle these things as I couldn't find any examples of any other components having to deal with anything like this.
