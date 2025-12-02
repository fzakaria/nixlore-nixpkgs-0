From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: The 'Mobile App' integration is required (yet it is installed)
Date: Tue, 02 Dec 2025 09:34:26 +0000
Message-ID: <466920.c3601091936@nixpkgs.nixlore.dev>
In-Reply-To: <466920@nixpkgs.nixlore.dev>
References: <466920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466920#issuecomment-3601091936
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try that and let you know how that works!

EDIT: Yup, that was in fact the issue, adding `mobile_app = {};` to the `config` worked!
