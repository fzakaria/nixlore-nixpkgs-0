From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: unpin google-genai; home-assistant-component-tests.google_generative_ai_conversation: disable non-robust test
Date: Sat, 03 Jan 2026 17:26:04 +0000
Message-ID: <476624.c3707221432@nixpkgs.nixlore.dev>
In-Reply-To: <476624@nixpkgs.nixlore.dev>
References: <476624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476624#issuecomment-3707221432
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you know this doesn't break the Home Assistant component?

A few reasons:
1. from my review of the component's source, it seems that they did not code in such a way that adding new fields to the dict breaks it,
2. all tests other than the failing one pass, and
3. when patched to expect the hard-coded output to have those two additional fields, the test at issue passes.

But sure, we can leave the override in until they update.
