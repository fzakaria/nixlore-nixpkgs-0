From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-copilot-app: 1.1.32 -> 1.6.2
Date: Thu, 26 Nov 2026 14:55:46 +0000
Message-ID: <592113.c7195536271@nixpkgs.nixlore.dev>
In-Reply-To: <592113@nixpkgs.nixlore.dev>
References: <592113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592113#issuecomment-7195536271
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/882ac6f7-ded7-4f9e-9de6-3b2a7e3b2843

Here's what I'm seeing.
"View Details" just results in:

> Failed to list plugins
> Broken pipe (os error 32)

If I open settings and use the search box to search for "plugins" it shows me an item I can't find in the settings manually under a section called "customize". This seems to be reaching out to use a downloaded version of the copilot-api.

LMK if this isn't available for you, it may be a preview option and if so we can continue as-is. I just want to check before we merge that there's not a broken functionality for GA users.
