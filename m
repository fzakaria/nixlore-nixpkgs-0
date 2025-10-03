From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3.pkgs.pydantic: build offline documentation
Date: Fri, 03 Oct 2025 15:36:52 +0000
Message-ID: <448269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448269
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since documentation is built in a separate derivation to avoid infinite recursion, this is a no-rebuild change.

- Built on platform:
  - [x] x86_64-linux

Content of python3.pkgs.pydantic.doc
```
./result
└── share
    └── doc
        └── python3.13-pydantic-2.12.4
            ├── 404.html
            ├── api
            │   ├── alias_generators
            │   │   └── index.html
            │   ├── aliases
            │   │   └── index.html
            │   ├── annotated_handlers
            │   │   └── index.html
            │   ├── base_model
            │   │   └── index.html
            │   ├── color
            │   │   └── index.html
            │   ├── config
            │   │   └── index.html
            │   ├── dataclasses
            │   │   └── index.html
            │   ├── errors
            │   │   └── index.html
            │   ├── experimental
            │   │   └── index.html
            │   ├── fields
            │   │   └── index.html
            │   ├── functional_serializers
            │   │   └── index.html
            │   ├── functional_validators
            │   │   └── index.html
            │   ├── json_schema
            │   │   └── index.html
            │   ├── main
            │   │   └── index.html
            │   ├── networks
            │   │   └── index.html
            │   ├── pydantic_core
            │   │   └── index.html
            │   ├── pydantic_core_init
            │   │   └── index.html
            │   ├── pydantic_core_schema
            │   │   └── index.html
            │   ├── pydantic_extra_types_color
            │   │   └── index.html
            │   ├── pydantic_extra_types_coordinate
            │   │   └── index.html
            │   ├── pydantic_extra_types_country
            │   │   └── index.html
            │   ├── pydantic_extra_types_currency_code
            │   │   └── index.html
            │   ├── pydantic_extra_types_isbn
            │   │   └── index.html
            │   ├── pydantic_extra_types_language_code
            │   │   └── index.html
            │   ├── pydantic_extra_types_mac_address
            │   │   └── index.html
            │   ├── pydantic_extra_types_payment
            │   │   └── index.html
            │   ├── pydantic_extra_types_pendulum_dt
            │   │   └── index.html
            │   ├── pydantic_extra_types_phone_numbers
            │   │   └── index.html
            │   ├── pydantic_extra_types_routing_number
            │   │   └── index.html
            │   ├── pydantic_extra_types_routing_numbers
            │   │   └── index.html
            │   ├── pydantic_extra_types_script_code
            │   │   └── index.html
            │   ├── pydantic_extra_types_semantic_version
            │   │   └── index.html
            │   ├── pydantic_extra_types_timezone_name
            │   │   └── index.html
            │   ├── pydantic_extra_types_ulid
            │   │   └── index.html
            │   ├── pydantic_settings
            │   │   └── index.html
            │   ├── root_model
            │   │   └── index.html
            │   ├── standard_library_types
            │   │   └── index.html
            │   ├── type_adapter
            │   │   └── index.html
            │   ├── types
            │   │   └── index.html
            │   ├── validate_call
            │   │   └── index.html
            │   └── version
            │       └── index.html
            ├── architecture
            │   └── index.html
            ├── assets
            │   ├── _mkdocstrings.css
            │   ├── images
            │   │   └── favicon.png
            │   ├── javascripts
            │   │   ├── bundle.e71a0d61.min.js
            │   │   ├── bundle.e71a0d61.min.js.map
            │   │   ├── lunr
            │   │   │   ├── min
            │   │   │   │   ├── lunr.ar.min.js
            │   │   │   │   ├── lunr.da.min.js
            │   │   │   │   ├── lunr.de.min.js
            │   │   │   │   ├── lunr.du.min.js
            │   │   │   │   ├── lunr.el.min.js
            │   │   │   │   ├── lunr.es.min.js
            │   │   │   │   ├── lunr.fi.min.js
            │   │   │   │   ├── lunr.fr.min.js
            │   │   │   │   ├── lunr.he.min.js
            │   │   │   │   ├── lunr.hi.min.js
            │   │   │   │   ├── lunr.hu.min.js
            │   │   │   │   ├── lunr.hy.min.js
            │   │   │   │   ├── lunr.it.min.js
            │   │   │   │   ├── lunr.ja.min.js
            │   │   │   │   ├── lunr.jp.min.js
            │   │   │   │   ├── lunr.kn.min.js
            │   │   │   │   ├── lunr.ko.min.js
            │   │   │   │   ├── lunr.multi.min.js
            │   │   │   │   ├── lunr.nl.min.js
            │   │   │   │   ├── lunr.no.min.js
            │   │   │   │   ├── lunr.pt.min.js
            │   │   │   │   ├── lunr.ro.min.js
            │   │   │   │   ├── lunr.ru.min.js
            │   │   │   │   ├── lunr.sa.min.js
            │   │   │   │   ├── lunr.stemmer.support.min.js
            │   │   │   │   ├── lunr.sv.min.js
            │   │   │   │   ├── lunr.ta.min.js
            │   │   │   │   ├── lunr.te.min.js
            │   │   │   │   ├── lunr.th.min.js
            │   │   │   │   ├── lunr.tr.min.js
            │   │   │   │   ├── lunr.vi.min.js
            │   │   │   │   └── lunr.zh.min.js
            │   │   │   ├── tinyseg.js
            │   │   │   └── wordcut.js
            │   │   └── workers
            │   │       ├── search.7a47a382.min.js
            │   │       └── search.7a47a382.min.js.map
            │   └── stylesheets
            │       ├── main.618322db.min.css
            │       ├── main.618322db.min.css.map
            │       ├── palette.ab4e12ef.min.css
            │       └── palette.ab4e12ef.min.css.map
            ├── badge
            │   ├── v1.json
            │   └── v2.json
            ├── blog
            │   ├── pydantic-v2
            │   │   └── index.html
            │   ├── pydantic-v2-alpha
            │   │   └── index.html
            │   └── pydantic-v2-final
            │       └── index.html
            ├── changelog
            │   └── index.html
            ├── concepts
            │   ├── alias
            │   │   └── index.html
            │   ├── config
            │   │   └── index.html
            │   ├── conversion_table
            │   │   └── index.html
            │   ├── dataclasses
            │   │   └── index.html
            │   ├── experimental
            │   │   └── index.html
            │   ├── fields
            │   │   └── index.html
            │   ├── forward_annotations
            │   │   └── index.html
            │   ├── json
            │   │   └── index.html
            │   ├── json_schema
            │   │   └── index.html
            │   ├── models
            │   │   └── index.html
            │   ├── performance
            │   │   └── index.html
            │   ├── postponed_annotations
            │   │   └── index.html
            │   ├── pydantic_settings
            │   │   └── index.html
            │   ├── serialization
            │   │   └── index.html
            │   ├── strict_mode
            │   │   └── index.html
            │   ├── type_adapter
            │   │   └── index.html
            │   ├── types
            │   │   └── index.html
            │   ├── unions
            │   │   └── index.html
            │   ├── validation_decorator
            │   │   └── index.html
            │   └── validators
            │       └── index.html
            ├── contributing
            │   └── index.html
            ├── datamodel_code_generator
            │   └── index.html
            ├── errors
            │   ├── errors
            │   │   └── index.html
            │   ├── usage_errors
            │   │   └── index.html
            │   └── validation_errors
            │       └── index.html
            ├── examples
            │   ├── custom_validators
            │   │   └── index.html
            │   ├── dynamic_models
            │   │   └── index.html
            │   ├── files
            │   │   └── index.html
            │   ├── orms
            │   │   └── index.html
            │   ├── queues
            │   │   └── index.html
            │   ├── requests
            │   │   └── index.html
            │   ├── secrets
            │   │   └── index.html
            │   └── validators
            │       └── index.html
            ├── extra
            │   ├── algolia.js
            │   ├── feedback.js
            │   ├── fluff.js
            │   ├── mathjax.js
            │   ├── terminal.css
            │   └── tweaks.css
            ├── favicon.png
            ├── help_with_pydantic
            │   └── index.html
            ├── hypothesis_plugin
            │   └── index.html
            ├── img
            │   ├── basic_logfire.png
            │   ├── logfire-pydantic-integration.png
            │   ├── logfire_instrument.png
            │   ├── logfire_span.png
            │   ├── pyrefly.png
            │   ├── rich_pydantic.png
            │   ├── vs_code_01.png
            │   ├── vs_code_02.png
            │   ├── vs_code_03.png
            │   ├── vs_code_04.png
            │   ├── vs_code_05.png
            │   ├── vs_code_06.png
            │   ├── vs_code_07.png
            │   └── vs_code_08.png
            ├── index.html
            ├── install
            │   └── index.html
            ├── integrations
            │   ├── aws_lambda
            │   │   └── index.html
            │   ├── datamodel_code_generator
            │   │   └── index.html
            │   ├── devtools
            │   │   └── index.html
            │   ├── documentation
            │   │   └── index.html
            │   ├── hypothesis
            │   │   └── index.html
            │   ├── linting
            │   │   └── index.html
            │   ├── llms
            │   │   └── index.html
            │   ├── logfire
            │   │   └── index.html
            │   ├── mypy
            │   │   └── index.html
            │   ├── pycharm
            │   │   └── index.html
            │   ├── pyrefly
            │   │   └── index.html
            │   ├── rich
            │   │   └── index.html
            │   └── visual_studio_code
            │       └── index.html
            ├── internals
            │   ├── architecture
            │   │   └── index.html
            │   └── resolving_annotations
            │       └── index.html
            ├── logo-white.svg
            ├── logos
            │   ├── adobe_logo.png
            │   ├── amazon_logo.png
            │   ├── anthropic_logo.png
            │   ├── apple_logo.png
            │   ├── asml_logo.png
            │   ├── astrazeneca_logo.png
            │   ├── cisco_logo.png
            │   ├── comcast_logo.png
            │   ├── datadog_logo.png
            │   ├── facebook_logo.png
            │   ├── github_logo.png
            │   ├── google_logo.png
            │   ├── hsbc_logo.png
            │   ├── ibm_logo.png
            │   ├── intel_logo.png
            │   ├── intuit_logo.png
            │   ├── ipcc_logo.png
            │   ├── jpmorgan_logo.png
            │   ├── jupyter_logo.png
            │   ├── microsoft_logo.png
            │   ├── molssi_logo.png
            │   ├── nasa_logo.png
            │   ├── netflix_logo.png
            │   ├── nsa_logo.png
            │   ├── nvidia_logo.png
            │   ├── openai_logo.png
            │   ├── oracle_logo.png
            │   ├── palantir_logo.png
            │   ├── qualcomm_logo.png
            │   ├── redhat_logo.png
            │   ├── revolut_logo.png
            │   ├── robusta_logo.png
            │   ├── salesforce_logo.png
            │   ├── starbucks_logo.png
            │   ├── ti_logo.png
            │   ├── twilio_logo.png
            │   ├── twitter_logo.png
            │   └── ukhomeoffice_logo.png
            ├── migration
            │   └── index.html
            ├── mypy_plugin
            │   └── index.html
            ├── objects.inv
            ├── pycharm_plugin
            │   └── index.html
            ├── pydantic_people
            │   └── index.html
            ├── search
            │   └── search_index.json
            ├── sitemap.xml
            ├── sitemap.xml.gz
            ├── theme
            │   ├── main.html
            │   ├── mkdocs_run_deps.html
            │   └── partials
            │       └── search.html
            ├── usage
            │   ├── computed_fields
            │   │   └── index.html
            │   ├── conversion_table
            │   │   └── index.html
            │   ├── dataclasses
            │   │   └── index.html
            │   ├── devtools
            │   │   └── index.html
            │   ├── errors
            │   │   └── index.html
            │   ├── fields
            │   │   └── index.html
            │   ├── json_schema
            │   │   └── index.html
            │   ├── linting
            │   │   └── index.html
            │   ├── model_config
            │   │   └── index.html
            │   ├── models
            │   │   └── index.html
            │   ├── mypy
            │   │   └── index.html
            │   ├── postponed_annotations
            │   │   └── index.html
            │   ├── pydantic_settings
            │   │   └── index.html
            │   ├── rich
            │   │   └── index.html
            │   ├── serialization
            │   │   └── index.html
            │   ├── strict_mode
            │   │   └── index.html
            │   ├── type_adapter
            │   │   └── index.html
            │   ├── types
            │   │   ├── booleans
            │   │   │   └── index.html
            │   │   ├── bytesize
            │   │   │   └── index.html
            │   │   ├── callables
            │   │   │   └── index.html
            │   │   ├── custom
            │   │   │   └── index.html
            │   │   ├── datetime
            │   │   │   └── index.html
            │   │   ├── dicts_mapping
            │   │   │   └── index.html
            │   │   ├── encoded
            │   │   │   └── index.html
            │   │   ├── enum
            │   │   │   └── index.html
            │   │   ├── enums
            │   │   │   └── index.html
            │   │   ├── extra_types
            │   │   │   ├── color_types
            │   │   │   │   └── index.html
            │   │   │   ├── coordinate
            │   │   │   │   └── index.html
            │   │   │   ├── extra_types
            │   │   │   │   └── index.html
            │   │   │   ├── mac_address
            │   │   │   │   └── index.html
            │   │   │   ├── payment_cards
            │   │   │   │   └── index.html
            │   │   │   ├── phone_numbers
            │   │   │   │   └── index.html
            │   │   │   └── routing_numbers
            │   │   │       └── index.html
            │   │   ├── file_types
            │   │   │   └── index.html
            │   │   ├── index.html
            │   │   ├── json
            │   │   │   └── index.html
            │   │   ├── list_types
            │   │   │   └── index.html
            │   │   ├── number_types
            │   │   │   └── index.html
            │   │   ├── secrets
            │   │   │   └── index.html
            │   │   ├── sequence_iterable
            │   │   │   └── index.html
            │   │   ├── set_types
            │   │   │   └── index.html
            │   │   ├── standard_types
            │   │   │   └── index.html
            │   │   ├── strict_types
            │   │   │   └── index.html
            │   │   ├── string_types
            │   │   │   └── index.html
            │   │   ├── types
            │   │   │   └── index.html
            │   │   ├── types_fields
            │   │   │   └── index.html
            │   │   ├── typevars
            │   │   │   └── index.html
            │   │   ├── unions
            │   │   │   └── index.html
            │   │   ├── urls
            │   │   │   └── index.html
            │   │   └── uuids
            │   │       └── index.html
            │   ├── validation_decorator
            │   │   └── index.html
            │   ├── validation_errors
            │   │   └── index.html
            │   └── validators
            │       └── index.html
            ├── version-compatibility
            │   └── index.html
            ├── version-policy
            │   └── index.html
            ├── visual_studio_code
            │   └── index.html
            └── why
                └── index.html

185 directories, 273 files
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/448269
base-commit: f4ad4aa87dc7c1ff26efb05c6a7e589379d6509f
