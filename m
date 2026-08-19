From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-treebeard: 4.8.0 -> 7.0.0
Date: Wed, 19 Aug 2026 15:27:31 +0000
Message-ID: <496228.c5344291288@nixpkgs.nixlore.dev>
In-Reply-To: <496228@nixpkgs.nixlore.dev>
References: <496228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496228#issuecomment-5344291288
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496228`
Commit: `1b0e8b8752f68f3cfdd646d5ad65cb0c741e4e08`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- froide
- froide-govplan
- python313Packages.django-filingcabinet
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-localize
- python313Packages.wagtail-modeladmin
- python314Packages.django-filingcabinet
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.wagtail-localize
- python314Packages.wagtail-modeladmin

  :white_check_mark: 10 packages built:

- lasuite-docs
- python313Packages.django-cms
- python313Packages.django-treebeard
- python313Packages.djangocms-alias
- python313Packages.djangocms-text-ckeditor
- python314Packages.django-cms
- python314Packages.django-treebeard
- python314Packages.djangocms-alias
- python314Packages.djangocms-text-ckeditor
- tandoor-recipes

---

Error logs: `x86_64-linux`

python313Packages.django-filingcabinet
<pre>ERROR tests/test_page_api_filters.py::test_page_api_filter_number - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_page_api_filters.py::test_page_api_filter_collection_directory - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_page_api_filters.py::test_document_api_filter_document - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_page_api_filters.py::test_document_api_filter_portal - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_page_api_filters.py::test_document_api_filter_data_filters - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_page_api_filters.py::test_page_api_filter_tags - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_page_api_filters.py::test_page_api_filter_created_at - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_portal_views.py::test_portal_detail - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_portal_views.py::test_portal_detail_private - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_portal_views.py::test_portal_detail_slug_behavior - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_services.py::test_table_detection - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_services.py::test_zip_unpacking - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_services.py::test_processing_document - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_unlisted.py::test_unlisted_document_needs_slug - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_unlisted.py::test_list_unlisted_document_api - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_unlisted.py::test_retrieve_unlisted_document_api - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_unlisted.py::test_unlisted_documentcollection_needs_slug - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_unlisted.py::test_list_unlisted_documentcollection_api - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_unlisted.py::test_retrieve_unlisted_documentcollection_api - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
================= 2 passed, 6 deselected, 47 errors in 30.99s ==================</pre>

python313Packages.wagtail
<pre>adding &#x27;wagtail-7.4.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;wagtail-7.4.2.dist-info/METADATA&#x27;
adding &#x27;wagtail-7.4.2.dist-info/WHEEL&#x27;
adding &#x27;wagtail-7.4.2.dist-info/entry_points.txt&#x27;
adding &#x27;wagtail-7.4.2.dist-info/top_level.txt&#x27;
adding &#x27;wagtail-7.4.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built wagtail-7.4.2-py3-none-any.whl
Finished creating a wheel...
~/source/dist ~/source
Unpacking to: unpacked/wagtail-7.4.2...OK
Repacking wheel as ./wagtail-7.4.2-py3-none-any.whl...OK
~/source
Finished executing pypaBuildPhase
buildPhase completed in 3 minutes 18 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for wagtail-7.4.2-py3-none-any.whl
  - django-treebeard&lt;6.0,&gt;=4.8 not satisfied by version 7.0.0</pre>

python314Packages.django-filingcabinet
<pre>ERROR tests/test_page_api_filters.py::test_page_api_filter_number - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_page_api_filters.py::test_page_api_filter_collection_directory - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_page_api_filters.py::test_document_api_filter_document - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_page_api_filters.py::test_document_api_filter_portal - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_page_api_filters.py::test_document_api_filter_data_filters - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_page_api_filters.py::test_page_api_filter_tags - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_page_api_filters.py::test_page_api_filter_created_at - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_portal_views.py::test_portal_detail - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_portal_views.py::test_portal_detail_private - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_portal_views.py::test_portal_detail_slug_behavior - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_services.py::test_table_detection - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_services.py::test_zip_unpacking - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_services.py::test_processing_document - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_unlisted.py::test_unlisted_document_needs_slug - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_unlisted.py::test_list_unlisted_document_api - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_unlisted.py::test_retrieve_unlisted_document_api - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_unlisted.py::test_unlisted_documentcollection_needs_slug - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_unlisted.py::test_list_unlisted_documentcollection_api - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
ERROR tests/test_unlisted.py::test_retrieve_unlisted_documentcollection_api - TypeError: NumConv.__init__() takes from 1 to 2 positional arguments but 3 ...
================= 2 passed, 6 deselected, 47 errors in 22.21s ==================</pre>

python314Packages.wagtail
<pre>adding &#x27;wagtail-7.4.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;wagtail-7.4.2.dist-info/METADATA&#x27;
adding &#x27;wagtail-7.4.2.dist-info/WHEEL&#x27;
adding &#x27;wagtail-7.4.2.dist-info/entry_points.txt&#x27;
adding &#x27;wagtail-7.4.2.dist-info/top_level.txt&#x27;
adding &#x27;wagtail-7.4.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built wagtail-7.4.2-py3-none-any.whl
Finished creating a wheel...
~/source/dist ~/source
Unpacking to: unpacked/wagtail-7.4.2...OK
Repacking wheel as ./wagtail-7.4.2-py3-none-any.whl...OK
~/source
Finished executing pypaBuildPhase
buildPhase completed in 3 minutes 17 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for wagtail-7.4.2-py3-none-any.whl
  - django-treebeard&lt;6.0,&gt;=4.8 not satisfied by version 7.0.0</pre>
