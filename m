From: "enzuru" <enzuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gnome: 49.4 -> 50.0
Date: Fri, 24 Apr 2026 21:09:40 +0000
Message-ID: <501286.c4316423889@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286#issuecomment-4316423889
X-GitHub-Login: enzuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @theCapypara, using this thread and the Matrix conversation, I was able to work with Claude to come up with a fix that I have tested successfully. The fixes are:

- Picking up the correct session name even when `DCONF_PROFILE` is not set
- Correct file permissions for the greeter

The PR is here: https://github.com/vitorpavani/nixpkgs/pull/1

https://github.com/user-attachments/assets/08918b2e-2875-4ae6-acba-db31fffa6c4e
