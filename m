From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Django 5.1 EOL
Date: Sat, 04 Oct 2025 13:40:33 +0000
Message-ID: <448536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448536
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://www.djangoproject.com/download/#:~:text=Supported%20Versions support for Django 5.1 is running out in December 2025. This means it cannot be a part of NixOS 25.11 and packages depending on it need to be migrated to 5.2 before the branch-off (cf. https://github.com/NixOS/nixpkgs/issues/443568).

The list of packages that are currently affected:

- [x] authentik (@jvanbruegge, @rissson) #456433
  - upstream still pins 5.1.x
- [x] pretalx (@mweinelt) https://github.com/NixOS/nixpkgs/pull/466632
  - support is available in 2025.2.0
- [x] weblate (@erictapen) https://github.com/NixOS/nixpkgs/pull/454952
  - current version supports 5.2, but blocked by dependency
    - https://github.com/django-crispy-forms/crispy-bootstrap3/issues/12

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448536
