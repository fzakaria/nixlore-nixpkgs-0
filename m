From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] update-python-libraries: support GitHub repositories with tag releases only
Date: Thu, 21 Aug 2025 22:46:15 +0000
Message-ID: <435695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435695
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Certain repositories such as https://github.com/django/asgiref do not contain any stable releases in the GitHub parlance but tags.

Those tags are still releases.

These repositories are important.

Let's expand the capabilities of update-python-libraries to make the life of the hero making Python packages up-to-date.

## Things done

- Tested, as applicable:
  - [x] Tested on asgiref.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/435695
base-commit: 5acdd7e27ae15ba3757ce2948bcc6c178693ca3c
