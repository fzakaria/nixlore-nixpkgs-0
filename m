From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Django 4 EOL
Date: Sun, 15 Feb 2026 23:55:04 +0000
Message-ID: <490868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490868
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Django 4.2.x release track will reach its end of life on April 30th 2026 and as such cannot be part of NixOS 26.05.

The following packages are still consuming `django_4` and should look into migrating off of it asap;

- [x] mailman @alyssais 
  - https://gitlab.com/mailman/django-mailman3/-/merge_requests/331
- [x] pretix @mweinelt 
  - https://github.com/pretix/pretix/pull/5709

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490868
